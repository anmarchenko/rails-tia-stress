# frozen_string_literal: true

module WorkloadPaths
  class Path1991
    INDEX = 1991
    MODEL_OFFSETS = [31, 84, 51, 3, 24, 60, 190, 68, 90, 58].freeze
    SALT = 21693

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
