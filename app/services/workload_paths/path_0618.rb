# frozen_string_literal: true

module WorkloadPaths
  class Path0618
    INDEX = 618
    MODEL_OFFSETS = [26, 17, 29, 107, 73, 121, 117].freeze
    SALT = 60659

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
