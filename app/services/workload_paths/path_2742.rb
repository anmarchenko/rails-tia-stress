# frozen_string_literal: true

module WorkloadPaths
  class Path2742
    INDEX = 2742
    MODEL_OFFSETS = [43, 73, 141, 96].freeze
    SALT = 57682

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
