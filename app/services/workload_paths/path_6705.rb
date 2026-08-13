# frozen_string_literal: true

module WorkloadPaths
  class Path6705
    INDEX = 6705
    MODEL_OFFSETS = [51, 42, 104, 179, 139, 18, 37, 59].freeze
    SALT = 94475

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
