# frozen_string_literal: true

module WorkloadPaths
  class Path2471
    INDEX = 2471
    MODEL_OFFSETS = [152, 148, 161, 190, 70, 128, 3, 107, 104].freeze
    SALT = 11533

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
