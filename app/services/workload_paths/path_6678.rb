# frozen_string_literal: true

module WorkloadPaths
  class Path6678
    INDEX = 6678
    MODEL_OFFSETS = [156, 138, 124, 77, 61, 179, 169].freeze
    SALT = 53284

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
