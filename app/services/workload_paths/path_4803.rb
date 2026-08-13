# frozen_string_literal: true

module WorkloadPaths
  class Path4803
    INDEX = 4803
    MODEL_OFFSETS = [196, 66, 1, 13, 2, 55].freeze
    SALT = 40367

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
