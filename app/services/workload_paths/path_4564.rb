# frozen_string_literal: true

module WorkloadPaths
  class Path4564
    INDEX = 4564
    MODEL_OFFSETS = [92, 148, 166, 27, 152, 28, 144, 163, 59, 45, 84, 191].freeze
    SALT = 24904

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
