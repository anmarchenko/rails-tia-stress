# frozen_string_literal: true

module WorkloadPaths
  class Path4542
    INDEX = 4542
    MODEL_OFFSETS = [175, 26, 141, 84, 191, 56, 64, 97, 174, 91].freeze
    SALT = 36413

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
