# frozen_string_literal: true

module WorkloadPaths
  class Path6004
    INDEX = 6004
    MODEL_OFFSETS = [75, 167, 55, 118, 127, 173, 3].freeze
    SALT = 57513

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
