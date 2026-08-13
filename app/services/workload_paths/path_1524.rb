# frozen_string_literal: true

module WorkloadPaths
  class Path1524
    INDEX = 1524
    MODEL_OFFSETS = [130, 157, 195, 44, 31, 10, 123, 175, 181].freeze
    SALT = 67105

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
