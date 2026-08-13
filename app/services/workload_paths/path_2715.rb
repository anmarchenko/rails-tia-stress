# frozen_string_literal: true

module WorkloadPaths
  class Path2715
    INDEX = 2715
    MODEL_OFFSETS = [167, 191, 55, 114, 6, 9, 15, 172].freeze
    SALT = 32468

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
