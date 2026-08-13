# frozen_string_literal: true

module WorkloadPaths
  class Path4613
    INDEX = 4613
    MODEL_OFFSETS = [12, 138, 36, 31, 29, 48, 98, 174, 33, 125, 62].freeze
    SALT = 52753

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
