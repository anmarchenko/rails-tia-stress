# frozen_string_literal: true

module WorkloadPaths
  class Path4337
    INDEX = 4337
    MODEL_OFFSETS = [25, 136, 172, 191, 188, 169].freeze
    SALT = 86964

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
