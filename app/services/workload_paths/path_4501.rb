# frozen_string_literal: true

module WorkloadPaths
  class Path4501
    INDEX = 4501
    MODEL_OFFSETS = [174, 124, 100].freeze
    SALT = 24979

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
