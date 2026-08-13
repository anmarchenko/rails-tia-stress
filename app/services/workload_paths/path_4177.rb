# frozen_string_literal: true

module WorkloadPaths
  class Path4177
    INDEX = 4177
    MODEL_OFFSETS = [7, 125, 188, 90, 109, 176, 175, 120, 73, 144].freeze
    SALT = 67955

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
