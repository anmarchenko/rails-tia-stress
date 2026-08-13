# frozen_string_literal: true

module WorkloadPaths
  class Path6538
    INDEX = 6538
    MODEL_OFFSETS = [186, 62, 174, 104, 197, 180, 129, 137, 102, 80, 7, 175].freeze
    SALT = 56579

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
