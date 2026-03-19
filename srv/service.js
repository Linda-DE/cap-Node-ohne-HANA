const cds = require('@sap/cds');

class MeteringService extends cds.ApplicationService {
  async init() {
    // 创建前校验
    this.before('CREATE', 'Meterings', async (req) => {
      await this.validateMeteringValue(req.data, null);
    });

    // 更新前校验
    this.before('UPDATE', 'Meterings', async (req) => {
      await this.validateMeteringValue(req.data, req.params[0]);
    });

    // 你是谁 - 返回服务身份信息
    this.on('WhoAreYou', async () => {
      return 'I am the MeteringService – a CAP Node.js service for recording and managing energy consumption data.';
    });

    await super.init();
  }

  async validateMeteringValue(newData, excludeId) {
    console.log('▶️ 开始校验:', { newData, excludeId });

    // 检查必填字段
    if (!newData.MeteringValue || newData.MeteringValue === null || newData.MeteringValue === undefined) {
      const error = new Error('❌ MeteringValue 是必填字段，不能为空。');
      error.code = 400;
      throw error;
    }

    if (!newData.MeteringDate || newData.MeteringDate === null || newData.MeteringDate === undefined) {
      const error = new Error('❌ MeteringDate 是必填字段，不能为空。');
      error.code = 400;
      throw error;
    }

    // 获取所有现有记录
    let query = SELECT.from('metering_Meterings');
    if (excludeId) {
      query = query.where(m => m`MeteringID != ${excludeId}`);
    }

    const existingRecords = await cds.run(query);
    console.log('📋 现有记录:', existingRecords);

    // 对每个现有记录进行比较
    for (const existing of existingRecords) {
      const newDate = new Date(newData.MeteringDate).getTime();
      const existingDate = new Date(existing.MeteringDate).getTime();

      console.log(`📅 日期对比: 新=${newDate}, 现有=${existingDate}`);

      if (newDate > existingDate) {
        console.log(`⏰ 新日期更晚`);

        if (newData.MeteringValue <= existing.MeteringValue) {
          const minValue = existing.MeteringValue + 0.001;
          console.log(`❌ 校验失败: ${newData.MeteringValue} <= ${existing.MeteringValue}`);

          const error = new Error(
            `⚠️ Ungültiger Eingabewert!\n\nDas Datum ${newData.MeteringDate} liegt nach ${existing.MeteringDate}.\nDer Wert muss größer als ${existing.MeteringValue} sein.\n\nBitte geben Sie einen Wert ein, der mindestens ${minValue.toFixed(3)} beträgt.`
          );
          error.code = 400;
          throw error;
        }
      }
    }

    console.log('✅ 校验通过');
  }
}

module.exports = MeteringService;
