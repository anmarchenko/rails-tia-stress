# frozen_string_literal: true

module WorkloadPaths
  class Path2987
    INDEX = 2987
    MODEL_OFFSETS = [186, 30, 58, 12, 131, 98, 66, 21, 111, 76, 80, 183].freeze
    SALT = 41272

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
