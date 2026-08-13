# frozen_string_literal: true

module WorkloadPaths
  class Path0561
    INDEX = 561
    MODEL_OFFSETS = [47, 118, 123, 67, 11, 93, 173, 160, 192].freeze
    SALT = 23912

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
