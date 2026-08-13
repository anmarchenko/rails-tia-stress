# frozen_string_literal: true

module WorkloadPaths
  class Path4074
    INDEX = 4074
    MODEL_OFFSETS = [135, 74, 109, 147, 56, 99, 129, 83, 84, 73, 192, 22].freeze
    SALT = 80849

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
