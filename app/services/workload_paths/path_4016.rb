# frozen_string_literal: true

module WorkloadPaths
  class Path4016
    INDEX = 4016
    MODEL_OFFSETS = [12, 15, 171].freeze
    SALT = 18858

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
