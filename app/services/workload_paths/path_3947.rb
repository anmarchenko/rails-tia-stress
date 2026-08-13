# frozen_string_literal: true

module WorkloadPaths
  class Path3947
    INDEX = 3947
    MODEL_OFFSETS = [150, 125, 149, 155, 84, 146, 8, 159].freeze
    SALT = 86094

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
