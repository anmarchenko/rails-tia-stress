# frozen_string_literal: true

module WorkloadPaths
  class Path4145
    INDEX = 4145
    MODEL_OFFSETS = [167, 124, 9, 114, 25, 162, 120, 144, 186, 30].freeze
    SALT = 54532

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
