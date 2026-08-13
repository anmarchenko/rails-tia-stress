# frozen_string_literal: true

module WorkloadPaths
  class Path4921
    INDEX = 4921
    MODEL_OFFSETS = [120, 172, 84, 162, 92, 184, 192, 35, 109, 138].freeze
    SALT = 79105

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
