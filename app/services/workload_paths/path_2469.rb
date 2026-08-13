# frozen_string_literal: true

module WorkloadPaths
  class Path2469
    INDEX = 2469
    MODEL_OFFSETS = [185, 126, 168, 198, 184, 41, 6, 155, 68, 170, 157, 125].freeze
    SALT = 35487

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
