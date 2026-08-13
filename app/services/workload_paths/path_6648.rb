# frozen_string_literal: true

module WorkloadPaths
  class Path6648
    INDEX = 6648
    MODEL_OFFSETS = [193, 21, 136, 47, 42, 71, 133, 130, 151, 143, 89, 35].freeze
    SALT = 11738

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
