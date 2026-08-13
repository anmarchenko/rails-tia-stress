# frozen_string_literal: true

module WorkloadPaths
  class Path6064
    INDEX = 6064
    MODEL_OFFSETS = [130, 65, 131, 63, 85, 36, 127].freeze
    SALT = 53094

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
