# frozen_string_literal: true

module WorkloadPaths
  class Path4239
    INDEX = 4239
    MODEL_OFFSETS = [163, 59, 25, 38, 153, 65, 109, 99, 87].freeze
    SALT = 73325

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
