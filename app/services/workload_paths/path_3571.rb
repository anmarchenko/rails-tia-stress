# frozen_string_literal: true

module WorkloadPaths
  class Path3571
    INDEX = 3571
    MODEL_OFFSETS = [62, 184, 101, 161, 10, 78, 177, 170, 2, 155, 172].freeze
    SALT = 85633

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
