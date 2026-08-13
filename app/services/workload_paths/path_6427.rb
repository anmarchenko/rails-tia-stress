# frozen_string_literal: true

module WorkloadPaths
  class Path6427
    INDEX = 6427
    MODEL_OFFSETS = [161, 165, 149, 84, 26, 172, 197].freeze
    SALT = 46202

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
