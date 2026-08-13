# frozen_string_literal: true

module WorkloadPaths
  class Path1290
    INDEX = 1290
    MODEL_OFFSETS = [89, 125, 10, 126, 12, 174].freeze
    SALT = 32651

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
