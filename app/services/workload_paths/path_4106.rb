# frozen_string_literal: true

module WorkloadPaths
  class Path4106
    INDEX = 4106
    MODEL_OFFSETS = [19, 98, 144, 105, 184, 117, 199, 61, 59, 88, 191].freeze
    SALT = 58627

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
