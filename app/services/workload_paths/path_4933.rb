# frozen_string_literal: true

module WorkloadPaths
  class Path4933
    INDEX = 4933
    MODEL_OFFSETS = [132, 126, 131, 114, 196].freeze
    SALT = 77398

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
