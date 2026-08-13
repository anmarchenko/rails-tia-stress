# frozen_string_literal: true

module WorkloadPaths
  class Path2666
    INDEX = 2666
    MODEL_OFFSETS = [86, 179, 74, 58, 148, 182, 124, 61, 65, 190, 92, 64].freeze
    SALT = 73306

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
