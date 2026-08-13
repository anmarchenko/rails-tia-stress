# frozen_string_literal: true

module WorkloadPaths
  class Path4475
    INDEX = 4475
    MODEL_OFFSETS = [121, 183, 19, 173, 74, 152, 108, 177, 90, 29, 11, 169].freeze
    SALT = 97316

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
