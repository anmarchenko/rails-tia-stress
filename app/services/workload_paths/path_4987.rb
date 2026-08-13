# frozen_string_literal: true

module WorkloadPaths
  class Path4987
    INDEX = 4987
    MODEL_OFFSETS = [186, 163, 36, 158, 166, 128, 124].freeze
    SALT = 90400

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
