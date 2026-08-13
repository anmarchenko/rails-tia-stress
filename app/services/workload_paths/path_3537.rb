# frozen_string_literal: true

module WorkloadPaths
  class Path3537
    INDEX = 3537
    MODEL_OFFSETS = [176, 112, 50, 136, 64, 7, 107, 100, 143, 38, 177].freeze
    SALT = 61669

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
