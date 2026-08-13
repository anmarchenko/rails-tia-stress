# frozen_string_literal: true

module WorkloadPaths
  class Path4172
    INDEX = 4172
    MODEL_OFFSETS = [139, 50, 30, 190, 171, 42, 36, 181, 161, 141, 196].freeze
    SALT = 12328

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
