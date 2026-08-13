# frozen_string_literal: true

module WorkloadPaths
  class Path4268
    INDEX = 4268
    MODEL_OFFSETS = [82, 191, 93, 127, 67, 83, 148, 29].freeze
    SALT = 55519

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
