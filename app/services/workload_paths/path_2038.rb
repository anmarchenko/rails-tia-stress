# frozen_string_literal: true

module WorkloadPaths
  class Path2038
    INDEX = 2038
    MODEL_OFFSETS = [178, 115, 31, 37, 129, 25, 29, 41, 162].freeze
    SALT = 42507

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
