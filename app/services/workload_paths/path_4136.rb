# frozen_string_literal: true

module WorkloadPaths
  class Path4136
    INDEX = 4136
    MODEL_OFFSETS = [169, 135, 156, 43, 196, 5, 80, 57, 72, 26].freeze
    SALT = 78708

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
