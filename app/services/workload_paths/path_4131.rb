# frozen_string_literal: true

module WorkloadPaths
  class Path4131
    INDEX = 4131
    MODEL_OFFSETS = [83, 130, 187, 135, 165, 191, 112, 134].freeze
    SALT = 34243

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
