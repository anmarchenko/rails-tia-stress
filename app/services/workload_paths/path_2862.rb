# frozen_string_literal: true

module WorkloadPaths
  class Path2862
    INDEX = 2862
    MODEL_OFFSETS = [80, 36, 61, 124, 183, 92, 131, 142, 29, 28].freeze
    SALT = 35736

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
