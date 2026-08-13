# frozen_string_literal: true

module WorkloadPaths
  class Path4481
    INDEX = 4481
    MODEL_OFFSETS = [45, 30, 150, 80, 101, 157, 137, 161, 47, 152].freeze
    SALT = 27295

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
