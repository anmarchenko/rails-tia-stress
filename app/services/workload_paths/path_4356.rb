# frozen_string_literal: true

module WorkloadPaths
  class Path4356
    INDEX = 4356
    MODEL_OFFSETS = [174, 156, 160, 126, 155, 102].freeze
    SALT = 65582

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
