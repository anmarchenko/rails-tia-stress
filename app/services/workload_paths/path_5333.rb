# frozen_string_literal: true

module WorkloadPaths
  class Path5333
    INDEX = 5333
    MODEL_OFFSETS = [29, 28, 132, 41, 153, 95].freeze
    SALT = 89199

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
