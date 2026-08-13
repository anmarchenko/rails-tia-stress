# frozen_string_literal: true

module WorkloadPaths
  class Path4073
    INDEX = 4073
    MODEL_OFFSETS = [41, 125, 111, 180, 150, 72, 76, 25].freeze
    SALT = 69204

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
