# frozen_string_literal: true

module WorkloadPaths
  class Path4567
    INDEX = 4567
    MODEL_OFFSETS = [166, 163, 21, 52, 101, 23, 51, 145, 91].freeze
    SALT = 22314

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
