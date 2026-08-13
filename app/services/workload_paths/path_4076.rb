# frozen_string_literal: true

module WorkloadPaths
  class Path4076
    INDEX = 4076
    MODEL_OFFSETS = [106, 76, 51, 79, 35, 144, 173, 156, 148, 60, 137, 75].freeze
    SALT = 46938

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
