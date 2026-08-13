# frozen_string_literal: true

module WorkloadPaths
  class Path6717
    INDEX = 6717
    MODEL_OFFSETS = [45, 170, 49, 108, 131, 60, 66, 146, 67, 12, 121, 116].freeze
    SALT = 50807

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
