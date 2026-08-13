# frozen_string_literal: true

module WorkloadPaths
  class Path6512
    INDEX = 6512
    MODEL_OFFSETS = [105, 150, 0, 129, 111, 87, 193, 149, 55, 25, 36, 109].freeze
    SALT = 20214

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
