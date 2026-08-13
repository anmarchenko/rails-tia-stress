# frozen_string_literal: true

module WorkloadPaths
  class Path0552
    INDEX = 552
    MODEL_OFFSETS = [60, 136, 150, 69, 42, 87, 151, 170, 126, 161, 71, 97].freeze
    SALT = 45384

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
