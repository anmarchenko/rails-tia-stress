# frozen_string_literal: true

module WorkloadPaths
  class Path6457
    INDEX = 6457
    MODEL_OFFSETS = [56, 118, 126, 172, 69, 157, 151, 182, 160, 193, 35].freeze
    SALT = 81981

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
