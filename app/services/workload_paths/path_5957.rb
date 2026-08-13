# frozen_string_literal: true

module WorkloadPaths
  class Path5957
    INDEX = 5957
    MODEL_OFFSETS = [98, 159, 185, 58, 156, 97, 127, 91, 44, 152, 37, 157].freeze
    SALT = 69233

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
