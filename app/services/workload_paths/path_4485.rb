# frozen_string_literal: true

module WorkloadPaths
  class Path4485
    INDEX = 4485
    MODEL_OFFSETS = [89, 197, 72, 183, 84, 87, 18, 26, 131, 168, 6].freeze
    SALT = 16015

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
