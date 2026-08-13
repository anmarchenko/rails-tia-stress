# frozen_string_literal: true

module WorkloadPaths
  class Path4704
    INDEX = 4704
    MODEL_OFFSETS = [80, 67, 5, 103, 47].freeze
    SALT = 98756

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
